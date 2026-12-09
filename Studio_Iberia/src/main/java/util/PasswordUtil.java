package util;

import java.security.SecureRandom;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public final class PasswordUtil {
    private static final int ITERACIONES = 160000;
    private static final int BITS = 256;
    private static final SecureRandom RANDOM = new SecureRandom();

    private PasswordUtil() { }

    public static String hash(String password) {
        byte[] salt = new byte[16];
        RANDOM.nextBytes(salt);
        byte[] derived = derivar(password.toCharArray(), salt, ITERACIONES);
        return "pbkdf2$" + ITERACIONES + "$" + Base64.getEncoder().encodeToString(salt)
                + "$" + Base64.getEncoder().encodeToString(derived);
    }

    public static boolean verificar(String password, String almacenada) {
        if (password == null || almacenada == null) return false;
        if (!almacenada.startsWith("pbkdf2$")) return password.equals(almacenada);
        try {
            String[] partes = almacenada.split("\\$", 4);
            int iteraciones = Integer.parseInt(partes[1]);
            byte[] salt = Base64.getDecoder().decode(partes[2]);
            byte[] esperado = Base64.getDecoder().decode(partes[3]);
            byte[] actual = derivar(password.toCharArray(), salt, iteraciones);
            if (actual.length != esperado.length) return false;
            int diferencia = 0;
            for (int i = 0; i < actual.length; i++) diferencia |= actual[i] ^ esperado[i];
            return diferencia == 0;
        } catch (RuntimeException e) {
            return false;
        }
    }

    public static boolean estaHasheada(String password) {
        return password != null && password.startsWith("pbkdf2$");
    }

    private static byte[] derivar(char[] password, byte[] salt, int iteraciones) {
        PBEKeySpec spec = new PBEKeySpec(password, salt, iteraciones, BITS);
        try {
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();
        } catch (Exception e) {
            throw new IllegalStateException("No se pudo procesar la contraseña.", e);
        } finally {
            spec.clearPassword();
        }
    }
}

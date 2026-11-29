package prueba;

import java.util.List;
import java.util.ArrayList;

/**
 * 
 * @author Ulises III
 */
public class Tienda {

    List<Producto> productos = new ArrayList<>();
    Producto producto = new Producto();
    public void agregarProducto(Producto p) {

        //productos.getId(p.setId(2)); //Así no
        productos.add(p); // Tienen que ser del mismo tipo , Producto con Producto , Int con Int
    }

    public Producto buscarPorId(int id) {
        
        int idViejo ;
                
                for(Producto p : productos){
                idViejo = p.id;
                
                 if ( id == idViejo ){
                 
                     System.out.println("id Encontrado :" + id);
                 }else if( id != idViejo){
                 
                     idViejo=0;
                     if (idViejo == 0) {
                         return null;
                     }
                 
                 }else{
                     System.out.println("No se ha encontrado ningún id así :" + id);
                 }
                
                }
       
        
       
                
                
    return Producto.;

    }

    boolean venderProducto(int id, int cantidad) {

        return true;

    }

    double calcularValorInventario() {

        return 1;
    }

}

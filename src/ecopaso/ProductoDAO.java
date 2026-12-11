package ecopaso;

import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {
    public static List<Producto> listar() {
        List<Producto> l = new ArrayList<Producto>();
        l.add(new Producto(1, "EcoRun Olivo", "Running", 1299.00, 25, "Suela de caucho reciclado y malla de botellas PET.", "olivo"));
        l.add(new Producto(2, "Brisa Urbana", "Urbano", 1099.00, 3, "Tenis casual con algodón orgánico.", "cielo"));
        l.add(new Producto(3, "Sendero Trail", "Trekking", 1599.00, 0, "Agarre para montaña, materiales biodegradables.", "olivo"));
        l.add(new Producto(4, "Nube Verde", "Urbano", 999.00, 40, "Ligero, vegano y sin pegamentos tóxicos.", "cielo"));
        l.add(new Producto(5, "Rio Flex", "Running", 1399.00, 4, "Amortiguación de espuma de caña de azúcar.", "cielo"));
        l.add(new Producto(6, "Pino Alto", "Trekking", 1799.00, 12, "Bota baja impermeable de corcho y cáñamo.", "olivo"));
        return l;
    }
    public static List<String> categorias() {
        List<String> c = new ArrayList<String>();
        c.add("Running"); c.add("Urbano"); c.add("Trekking");
        return c;
    }
}

package petstoreApiTest;

import com.intuit.karate.Runner;

public class PetStoreTest {
    public static void main(String[] args) {
        Runner.path("src/test/java/petstoreApiTest") // Ruta de la carpeta específica
                .outputCucumberJson(true) // Habilitar reporte Cucumber JSON
                .parallel(1); // Ejecutar de forma secuencial
    }
}




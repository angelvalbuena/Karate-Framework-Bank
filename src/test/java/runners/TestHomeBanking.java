package runners;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.AfterAll;

import java.awt.*;
import java.io.File;

public class TestHomeBanking {
    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:features/Banking/home.feature")
                     .tags("@Home")
                     .hook(new io.qameta.allure.karate.AllureKarate());
    }

    @AfterAll
    static void openReport() {
        try {
            File report = new File("target/allure-report/index.html");

            if (report.exists()) {
                Desktop.getDesktop().browse(report.toURI());
            } else {
                System.out.println("Allure report no existe. Asegúrate de generarlo antes.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

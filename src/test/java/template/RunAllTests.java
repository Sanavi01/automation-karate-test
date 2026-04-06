package template;

import com.intuit.karate.junit5.Karate;

class RunAllTests {

    @Karate.Test
    Karate runAll() {
        return Karate.run("classpath:template").relativeTo(getClass());
    }
}
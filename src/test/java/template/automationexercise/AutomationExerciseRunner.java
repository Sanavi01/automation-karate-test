package template.automationexercise;

import com.intuit.karate.junit5.Karate;

class AutomationExerciseRunner {

    @Karate.Test
    Karate testAutomationExercise() {
        return Karate.run("product-and-user-api-tests").relativeTo(getClass());
    }
}
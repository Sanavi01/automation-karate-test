package template.users;

import com.intuit.karate.junit5.Karate;

class CreateAccountRunner {

    @Karate.Test
    Karate testCreateAccount() {
        return Karate.run("create-account").relativeTo(getClass());
    }
}
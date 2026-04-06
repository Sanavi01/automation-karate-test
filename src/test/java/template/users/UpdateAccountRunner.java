package template.users;

import com.intuit.karate.junit5.Karate;

class UpdateAccountRunner {

    @Karate.Test
    Karate testUpdateAccount() {
        return Karate.run("update-account").relativeTo(getClass());
    }
}
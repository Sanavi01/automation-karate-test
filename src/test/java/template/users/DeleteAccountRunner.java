package template.users;

import com.intuit.karate.junit5.Karate;

class DeleteAccountRunner {

    @Karate.Test
    Karate testDeleteAccount() {
        return Karate.run("delete-account").relativeTo(getClass());
    }
}
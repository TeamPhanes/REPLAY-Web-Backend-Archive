package phanes.replay.user.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestParam;
import phanes.replay.user.dto.oauth.google.GooglePeopleResponse;

@FeignClient(name = "googlePeopleClient", url = "https://people.googleapis.com")
public interface GooglePeopleClient {

    @GetMapping("/v1/people/me")
    GooglePeopleResponse getPeopleInfo(@RequestHeader("Authorization") String authorization, @RequestParam("personFields") String personFields);
}

package phanes.replay.user.dto.user.request;

import jakarta.validation.constraints.Pattern;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserUpdateRq {

    private String nickname;
    private String comment;
    @Pattern(regexp = "true|false")
    private String emailMark;
    @Pattern(regexp = "true|false")
    private String genderMark;
}
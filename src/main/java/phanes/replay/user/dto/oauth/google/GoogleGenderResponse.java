package phanes.replay.user.dto.oauth.google;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GoogleGenderResponse {

    private String value;
    private String formattedValue;
}

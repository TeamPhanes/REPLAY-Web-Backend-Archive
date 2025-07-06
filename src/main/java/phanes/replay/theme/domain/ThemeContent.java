package phanes.replay.theme.domain;

import jakarta.persistence.*;
import lombok.Getter;

@Entity
@Getter
public class ThemeContent {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @OneToOne(fetch = FetchType.LAZY)
    private Theme theme;
    private String story;
    private String image;
    private Integer minPlayer;
    private Integer maxPlayer;
}
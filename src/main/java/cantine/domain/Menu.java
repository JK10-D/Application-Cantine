package cantine.domain;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.data.annotation.Id;
import org.springframework.data.annotation.Transient;
import org.springframework.format.annotation.DateTimeFormat;

import cantine.repository.MenuPlatRepository;
import cantine.repository.PlatRepository;
import cantine.repository.TypePlatRepository;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode( of = "idMenu" )
public class Menu {

	@Id
	private Long		idMenu;
	@DateTimeFormat( pattern = "yyyy-MM-dd" )
	private LocalDate	dateRepas;
	private int			effectif;

	@Transient
	private List<MenuPlat> menuPlats = new ArrayList<>();

	//-------
	// Actions
	//-------

	public void setMenuPlats( MenuPlatRepository menuPlatRepository ) {
		menuPlats = menuPlatRepository.findByIdMenu( idMenu );
	}

	public void updateMenuPlats( PlatRepository platRepository, TypePlatRepository typePlatRepository ) {
		for ( var item : menuPlats ) {
			item.setPlat( platRepository );
			if ( typePlatRepository != null ) {
				item.getPlat().setTypePlat( typePlatRepository );
			}
		}
	}
}

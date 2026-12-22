package iit.hdwp.sm.dao;

import iit.hdwp.sm.vo.MenuVO;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm01DAO extends EgovAbstractMapper {
	/**
	 * 메뉴 조회
	 * */
	public List<MenuVO> selectMenuList(EgovMap map) {
		return selectList("sm01.selectMenuList", map);
	}

	/**
	 * 메뉴 저장
	 * */
	public int menuSave(EgovMap map){
		System.out.println(map);
		String menuCd = (String) map.get("menuCd");
		Integer saveType = 0;
		if(StringUtils.isEmpty(menuCd)){
			insert("sm01.insertMenu", map);
			saveType = 1;
		}else{
			update("sm01.updateMenu", map);
			saveType = 2;
		}
		return saveType;
	}
}

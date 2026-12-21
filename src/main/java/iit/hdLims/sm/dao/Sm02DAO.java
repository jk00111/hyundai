package iit.hdLims.sm.dao;

import iit.hdLims.cm.vo.MenuVO;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm02DAO extends EgovAbstractMapper {

	private static final Logger log = LogManager.getLogger();

	public List<MenuVO> selectMenuList(EgovMap egovMap) {
		return selectList("sm02.selectMenuList", egovMap);
	}

	public int menuSave(EgovMap map) {
		String menuCd = (String) map.get("menuCd");
		Integer saveType = 0;
		if(StringUtils.isEmpty(menuCd)){
			insert("sm02.insertMenu", map);
			saveType = 1;
		}else{
			update("sm02.updateMenu", map);
			saveType = 2;
		}
		return saveType;
	}
}

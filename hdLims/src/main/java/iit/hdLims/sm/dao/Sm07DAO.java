package iit.hdLims.sm.dao;

import iit.hdLims.sm.vo.Sm07VO;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm07DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	public int entpSave(EgovMap map) {
		String entpIdx = (String) map.get("entpIdx");
		Integer saveType = 0;
		if(StringUtils.isEmpty(entpIdx)){
			insert("sm07.entpSave", map);
			saveType = 1;
		}else{
			update("sm07.entpUpdate", map);
			saveType = 2;
		}
		return saveType;
	}
	
	public List<Sm07VO> entpSelect(EgovMap egovMap) {
		return selectList("sm07.entpSelect", egovMap);
	}
}

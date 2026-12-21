package iit.hdLims.sl.dao;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sl01DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<EgovMap> selectListKdPrdlstCl(EgovMap map){
		return selectList("sl01.selectListKdPrdlstCl", map);
	}

	public void insertPrdlsts(EgovMap egovMap) {
		insert("sl01.insertPrdlsts", egovMap);

	}

	public void updatePrdlsts(EgovMap egovMap) {
		update("sl01.updatePrdlsts", egovMap);
	}
}

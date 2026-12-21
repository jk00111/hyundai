package iit.hdLims.cm.dao;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm12DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<EgovMap> selectListKaPrdlstSe(EgovMap map) {
		return selectList("cm12.selectListKaPrdlstSe", map);
	}

	public List<EgovMap> selectListKdPrdlstSe(EgovMap map) {
		return selectList("cm12.selectListKdPrdlstSe", map);
	}

	public List<EgovMap> selectListKaPrdlstItm(EgovMap map) {
		return selectList("cm12.selectListKaPrdlstItm", map);
	}

	public List<EgovMap> selectListKdPrdlstItm(EgovMap map) {
		return selectList("cm12.selectListKdPrdlstItm", map);
	}
}

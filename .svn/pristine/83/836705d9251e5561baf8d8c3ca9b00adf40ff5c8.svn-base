package iit.hdLims.sl.dao;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sl02DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<EgovMap> selectListKdSpec(EgovMap egovMap) throws Exception {
		return selectList("sl02.selectListKdSpec", egovMap);
	}

	public void insertKdSpecs(EgovMap egovMap) throws Exception {
		insert("sl02.insertKdSpecs", egovMap);

	}

	public void updateKdSpecs(EgovMap egovMap) throws Exception {
		update("sl02.updateKdSpecs", egovMap);
	}

	public void deleteKdSpecs(EgovMap egovMap) throws Exception {
		delete("sl02.deleteKdSpecs", egovMap);
	}

}

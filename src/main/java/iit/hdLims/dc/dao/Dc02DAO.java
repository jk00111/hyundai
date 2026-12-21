package iit.hdLims.dc.dao;

import iit.hdLims.dc.vo.Dc02VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Dc02DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Dc02VO> selectDcJudgeLst(EgovMap map) throws Exception {
		return selectList("dc02.selectDcJudgeLst", map);
	}

	public int updateDcJudge(EgovMap map) throws Exception {
		return update("dc02.updateDcJudge", map);
	}

	public int insertDcJudge(EgovMap map) throws Exception {
		return insert("dc02.insertDcJudge", map);
	}

	public int deleteDcJudge(EgovMap map) throws Exception {
		return delete("dc02.deleteDcJudge", map);
	}

	public int dc0201Mconfirm(EgovMap map) throws Exception {
		return update("dc02.dc0201Mconfirm", map);
	}
}

package iit.hdLims.om.dao;

import iit.hdLims.om.vo.Om02VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Om03DAO extends EgovAbstractMapper {

	public List<Om02VO> selectMyOmMtlrMstLst(EgovMap map) throws Exception {
		return selectList("om03.selectMyOmMtlrMstLst", map);
	}

	public List<Om02VO> selectOmOrdrReqLst(EgovMap map) throws Exception {
		return selectList("om03.selectOmOrdrReqLst", map);
	}

	public int insertOmOrdrReq(EgovMap map) throws Exception {
		return insert("om03.insertOmOrdrReq", map);
	}

	public int updateOmOrdrReq(EgovMap map) throws Exception {
		return update("om03.updateOmOrdrReq", map);
	}

	public int deleteOmOrdrReq(EgovMap map) throws Exception {
		return delete("om03.deleteOmOrdrReq", map);
	}

}

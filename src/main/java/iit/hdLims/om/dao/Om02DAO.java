package iit.hdLims.om.dao;

import iit.hdLims.om.vo.Om02SubVO;
import iit.hdLims.om.vo.Om02VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Om02DAO extends EgovAbstractMapper {

	public int chkOmOrdrInfo(EgovMap map) throws Exception {
		return selectOne("om02.chkOmOrdrInfo", map);
	}

	public int insertOmOrdr(EgovMap map) throws Exception {
		return insert("om02.insertOmOrdr", map);
	}

	public int insertOmOrdrInfo(EgovMap map) throws Exception {
		return insert("om02.insertOmOrdrInfo", map);
	}

	public int insertOmOrdrFix(EgovMap map) throws Exception {
		return insert("om02.insertOmOrdrFix", map);
	}

	public List<Om02VO> selectOmOrdrList(EgovMap map) throws Exception {
		return selectList("om02.selectOmOrdrList", map);
	}

	public EgovMap selectOmOrdrDetail(EgovMap map) throws Exception {
		return selectOne("om02.selectOmOrdrDetail", map);
	}

	public List<Om02SubVO> selectOmOrdrFixList(EgovMap map) throws Exception {
		return selectList("om02.selectOmOrdrFixList", map);
	}

	public int updateOmOrdr(EgovMap map) throws Exception {
		return update("om02.updateOmOrdr", map);
	}

	public int updateOmOrdrInfo(EgovMap map) throws Exception {
		return update("om02.updateOmOrdrInfo", map);
	}

	public int updateOmOrdrFix(EgovMap map) throws Exception {
		return update("om02.updateOmOrdrFix", map);
	}

	public EgovMap chkStateOmOrdrInfo(EgovMap map) throws Exception {
		return selectOne("om02.chkStateOmOrdrInfo", map);
	}



}

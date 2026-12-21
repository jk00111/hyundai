package iit.hdLims.om.dao;

import iit.hdLims.om.vo.Om07VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Om07DAO extends EgovAbstractMapper {

	public List<Om07VO> selectOmMtlrIvtrList(EgovMap map) throws Exception {
		return selectList("om07.selectOmMtlrIvtrList", map);
	}

	public int updateOmMtlrIvtrInLst(EgovMap map) throws Exception {
		return update("om07.updateOmMtlrIvtrInLst", map);
	}

}

package iit.hdLims.om.dao;

import iit.hdLims.om.vo.Om01VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Om09DAO extends EgovAbstractMapper {

	public List<Om01VO> selectOmMtlrMstMonthLst(EgovMap map) throws Exception {
		return selectList("om09.selectOmMtlrMstMonthLst", map);
	}

}

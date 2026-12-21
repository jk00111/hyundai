package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar05DAO extends EgovAbstractMapper {

	public List<ArReqVO> selectListArSeqFee(EgovMap egovMap) {
		return selectList("ar05.selectListArSeqFee", egovMap);
	}

	public List<ArReqVO> selectAccountList(EgovMap egovMap) {
		return selectList("ar05.selectAccountList", egovMap);
	}

	public int updateArSeqFee(EgovMap map){
		Integer saveType = 0;
			int update = update("ar05.updateArSeqFee", map);
			saveType = 1;
		return saveType;
	}
}

package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar14DAO extends EgovAbstractMapper {
	public List<ArReqVO> selectListReqReport(EgovMap egovMap){
		return selectList("ar14.selectListReqReport", egovMap);
	}

	public int ar1401PSave(EgovMap egovMap) throws Exception {
		return insert("ar14.ar1401PSave", egovMap);
	}
}

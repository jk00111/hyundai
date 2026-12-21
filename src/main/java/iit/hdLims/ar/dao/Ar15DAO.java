package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar15DAO extends EgovAbstractMapper {
	public List<ArReqVO> selectListReqStatus(EgovMap egovMap){
		return selectList("ar15.selectListReqStatus", egovMap);
	}

	public void reqCopy(EgovMap egovMap){
		update("ar15.reqCopy", egovMap);
	}

	public void skillApprReturnLine(EgovMap egovMap){
		update("ar15.skillApprReturnLine", egovMap);
	}

	public void skillApprReturnLineDtl(EgovMap egovMap){
		update("ar15.skillApprReturnLineDtl", egovMap);
	}

	public void skillApprReturnReq(EgovMap egovMap){
		update("ar15.skillApprReturnReq", egovMap);
	}

	public List<ArItmVO> selectListApprRgtDtl(EgovMap egovMap) throws Exception{
		return selectList("ar15.selectListApprRgtDtl", egovMap);
	}
}

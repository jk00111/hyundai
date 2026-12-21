package iit.hdLims.ar.service;

import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Ar05Service {

	public List<ArReqVO> selectListArSeqFee(EgovMap egovMap) throws Exception;

	public List<ArReqVO> selectAccountList(EgovMap egovMap) throws Exception;

	public int updateArSeqFee(EgovMap map)throws Exception;
}

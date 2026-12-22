package iit.hdwp.ap.service;

import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ap04Service {

	public List<ApprVO> selectListApprReject(EgovMap egovMap) throws Exception;

	public Integer delAppr(EgovMap egovMap);

}

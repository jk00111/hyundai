package iit.hdwp.ap.service;

import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ap02Service {

	public List<ApprVO> selectListApprIng(EgovMap egovMap) throws Exception;

}

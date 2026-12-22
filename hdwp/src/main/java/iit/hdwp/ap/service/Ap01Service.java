package iit.hdwp.ap.service;

import iit.hdwp.ap.vo.ApprVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ap01Service {

	public List<ApprVO> selectListSuspense(EgovMap egovMap) throws Exception;

}

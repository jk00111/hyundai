package iit.hdwp.cm.service;

import iit.hdwp.mn.vo.UserInfoVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm13Service {

	public List<UserInfoVO> selectListLabUser(EgovMap egovMap) throws Exception;
	public List<UserInfoVO> selectListLabUser2(EgovMap egovMap) throws Exception;
	public List<UserInfoVO> selectListLabUserAdd(EgovMap egovMap) throws Exception;

}

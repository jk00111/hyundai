package iit.hdwp.sm.service;

import iit.hdwp.mn.vo.UserInfoVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Sm04Service {

	public List<UserInfoVO> selectUserList(EgovMap egovMap) throws Exception;

	public List<UserInfoVO> selectSelUserList(EgovMap egovMap) throws Exception;

	public List<UserInfoVO> selectDrmUserList(EgovMap egovMap) throws Exception;

	public List<UserInfoVO> selectSelDrmUserList(EgovMap egovMap) throws Exception;

	public int saveSmUser(EgovMap egovMap) throws Exception;

	public int reSetPw(EgovMap egovMap) throws Exception;

	public Integer selectUserCnt(EgovMap egovMap) throws Exception;

	public int resetEndUser(EgovMap egovMap) throws Exception;

}

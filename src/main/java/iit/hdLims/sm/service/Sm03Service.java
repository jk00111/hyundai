package iit.hdLims.sm.service;

import iit.hdLims.cm.vo.OrganizationVO;
import iit.hdLims.mn.vo.UserInfoVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sm03Service {

	public List<UserInfoVO> selectUserList(EgovMap egovMap)throws Exception;
	public int reSetPw(EgovMap egovMap)throws Exception;
	public List<UserInfoVO> selectSelUserList(EgovMap egovMap) throws Exception;
	public List<UserInfoVO> selectDrmUserList(EgovMap egovMap) throws Exception;
	public List<UserInfoVO> selectSelDrmUserList(EgovMap egovMap) throws Exception;
	public int saveSmUser(EgovMap egovMap) throws Exception;
	public List<OrganizationVO> selectOrganizationList(EgovMap egovMap) throws Exception;


}

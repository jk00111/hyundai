package iit.hdLims.cm.service;

import iit.hdLims.mn.vo.UserInfoVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm11Service {

	public List<UserInfoVO> selectListLabUser(EgovMap egovMap) throws Exception;
}

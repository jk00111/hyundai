package iit.hdLims.mn.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.vo.UserInfoVO;

import java.util.List;
import java.util.Map;


public interface MnService {

	public List<Map<String, Object>> selectAllMenuList(EgovMap egovMap) throws Exception;

	UserInfoVO updateSubst(UserInfoVO vo);

	public EgovMap getMainCounts(EgovMap map) throws Exception;

	public int selectPopList(EgovMap map) throws Exception;

	public List<ArReqVO> selectPopListDtl(EgovMap map) throws Exception;

	public int donePopHidingTodayInArReq(EgovMap map) throws Exception;

	public int donePopHidingTodayInArItm(EgovMap map) throws Exception;

	public List<ArReqVO> selectMainPopBecauseThreedaysPastDueDate(EgovMap map) throws Exception;

    UserInfoVO endSubst(UserInfoVO vo);
}

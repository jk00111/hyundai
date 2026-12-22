package iit.hdwp.sm.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sm.service.Sm06Service;
import iit.hdwp.sm.vo.MenuVO;
import iit.hdwp.sm.vo.Sm06VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm06Controller {

	@Autowired
    private Sm06Service sm06Service;

	/**
	 * 로그 저장
	 *
	 * @param UserInfoVO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping("sm/useLogSave.hdwp")
	@ResponseBody
	public int useLogSave(HttpServletRequest request, MenuVO menuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(SessionCheck.getSession(request));
		egovMap.put("menuUrl", menuVO.getMenuUrl());
		if(egovMap.get("userIp") == null || egovMap.get("userIp").equals(""))
			egovMap.put("userIp", SessionCheck.getUserIp());
		return sm06Service.useLogSave(egovMap);
	}
	/**
	 * 웹포탈 사용 화면 이동
	 * @return "/sm/sm06"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm06.hdwp")
    public String sm06() throws Exception {
        return "/sm/sm0601M";
    }
    /**
	 * 로그 조회
	 *
	 * @param Sm06VO
	 * @return List<Sm06VO>
	 * @throws Exception
	 * @retrun List<Sm06VO>
	 */
	@RequestMapping("sm/selectWpUseLog.hdwp")
	@ResponseBody
	public List<Sm06VO> selectWpUseLog(HttpServletRequest request, Sm06VO sm06VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(sm06VO);
		return sm06Service.selectWpUseLog(map);
	}
}

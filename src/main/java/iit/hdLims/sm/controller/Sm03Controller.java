package iit.hdLims.sm.controller;

import iit.hdLims.cm.vo.OrganizationVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.service.Sm03Service;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import sun.misc.BASE64Encoder;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm03Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm03Service sm03Service;

	/**
	 * 사용자 관리 화면 이동
	 * @return "/sm/sm04"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm03.lims")
    public String sm04(HttpServletRequest request, Model medel) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	//medel.addAttribute("deptCd", userInfoVO.getDeptCd());
    	medel.addAttribute("rootDeptCd", userInfoVO.getRootDeptCd());
        return "/sm/sm0301M";
    }

	/**
	 * 사용자 목록 조회
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectUserList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectUserList(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm03Service.selectUserList(egovMap);
	}

	/**
	 * 사용자 목록 조회(부서별)
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectSelUserList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectSelUserList(HttpServletRequest request, UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm03Service.selectSelUserList(egovMap);
	}

	/**
	 * 사용자 목록 조회(연계)
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectDrmUserList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectDrmUserList(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm03Service.selectDrmUserList(egovMap);
	}

	/**
	 * 사용자 목록 조회(연계 부서별)
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectSelDrmUserList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectSelDrmUserList(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm03Service.selectSelDrmUserList(egovMap);
	}

	/**
	 * 사용자 저장
	 *
	 * @param MenuVO
	 * @return UserInfoVO
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/saveSmUser.lims", method=RequestMethod.POST)
	@ResponseBody
	public int saveSmUser(HttpServletRequest request,@RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("sessionId", session.getUserId());
		return sm03Service.saveSmUser(egovMap);
	}

	/**
	 * 사용자 비밀번호 초기화
	 *
	 * @param MenuVO
	 * @return UserInfoVO
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/reSetPw.lims", method=RequestMethod.POST)
	@ResponseBody
	public int reSetPw(HttpServletRequest request,@RequestBody UserInfoVO userInfoVO) throws Exception {
		BASE64Encoder encoder = new BASE64Encoder();
		userInfoVO.setPassword(encoder.encode(userInfoVO.getUserId().getBytes()));
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("sessionId", session.getUserId());
		return sm03Service.reSetPw(egovMap);
	}

	/**
	 * 조직도 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping("sm/organizationList.lims")
	@ResponseBody
	public List<OrganizationVO> organizationList(HttpServletRequest request, OrganizationVO oztVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(oztVO);
		return sm03Service.selectOrganizationList(egovMap);
	}

}

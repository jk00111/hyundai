package iit.hdwp.sm.controller;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.service.Sm04Service;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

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
public class Sm04Controller {

	@Autowired
    private Sm04Service sm04Service;

	/**
	 * 사용자 관리 화면 이동
	 * @return "/sm/sm04"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm04.hdwp")
    public String sm04(HttpServletRequest request, Model medel) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	//medel.addAttribute("deptCd", userInfoVO.getDeptCd());
    	medel.addAttribute("rootDeptCd", userInfoVO.getRootDeptCd());
        return "/sm/sm0401M";
    }

	/**
	 * 사용자 목록 조회
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectUserList(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm04Service.selectUserList(egovMap);
	}

	/**
	 * 사용자 목록 조회(부서별)
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectSelUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectSelUserList(HttpServletRequest request, UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm04Service.selectSelUserList(egovMap);
	}

	/**
	 * 사용자 목록 조회(연계)
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectDrmUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectDrmUserList(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm04Service.selectDrmUserList(egovMap);
	}

	/**
	 * 사용자 목록 조회(연계 부서별)
	 *
	 * @param MenuVO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<UserInfoVO>
	 */
	@RequestMapping(value="sm/selectSelDrmUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<UserInfoVO> selectSelDrmUserList(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm04Service.selectSelDrmUserList(egovMap);
	}

	/**
	 * 사용자 저장
	 *
	 * @param MenuVO
	 * @return UserInfoVO
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/saveSmUser.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int saveSmUser(HttpServletRequest request,@RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("sessionId", session.getUserId());
		return sm04Service.saveSmUser(egovMap);
	}

	/**
	 * 사용자 비밀번호 초기화
	 *
	 * @param MenuVO
	 * @return UserInfoVO
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/reSetPw.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int reSetPw(HttpServletRequest request,@RequestBody UserInfoVO userInfoVO) throws Exception {
		BASE64Encoder encoder = new BASE64Encoder();
		userInfoVO.setPassword(encoder.encode(userInfoVO.getUserId().getBytes()));
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("sessionId", session.getUserId());
		return sm04Service.reSetPw(egovMap);
	}

	/**
	 * @Method selectUserCnt
	 * @Date 2016. 6. 27.
	 * @EditHistory
	 *
	 * @Discript
	 * 사용자 추가시 사용자 아이디 중복검사
	 * @return Integer
	 */
	@RequestMapping(value="sm/selectUserCnt.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public Integer selectUserCnt(HttpServletRequest request, @RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm04Service.selectUserCnt(egovMap);
	}

	/**
	 * @Method resetEndUser
	 * @Date 2022. 09. 27.
	 * @EditHistory
	 *
	 * @Discript
	 * 초기화 버튼 누를시 퇴직 여부 N으로 체크된 유저 초기화
	 * @return Integer
	 */
	@RequestMapping(value="sm/resetEndUser.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int resetEndUser(HttpServletRequest request,@RequestBody UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return sm04Service.resetEndUser(egovMap);
	}

}

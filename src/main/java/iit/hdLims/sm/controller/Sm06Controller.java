package iit.hdLims.sm.controller;

import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.service.Sm06Service;
import iit.hdLims.sm.vo.RoleGpUserVO;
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

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm06Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm06Service sm06Service;

	/**
	 * 사용자별 권한관리 화면 이동
	 * @return "/sm/sm03"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm06.lims")
    public String sm03(HttpServletRequest request, Model medel) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	medel.addAttribute("deptCd", userInfoVO.getDeptCd());
    	medel.addAttribute("rootDeptCd", userInfoVO.getRootDeptCd());
        return "/sm/sm0601M";
    }

    /**
	 * 권한그룹 목록 조회
	 *
	 * @param MenuVO
	 * @return List<RoleGpVO>
	 * @throws Exception
	 * @retrun List<RoleGpVO>
	 */
	@RequestMapping(value="sm/selectRoleUserList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<RoleGpUserVO> selectRoleUserList(HttpServletRequest request, @RequestBody RoleGpUserVO roleGpUserVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpUserVO);
		return sm06Service.selectRoleUserList(egovMap);
	}

	/**
	 * 권한별 유저 저장
	 *
	 * @param MenuVO
	 * @return List<roleGpVO>
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/roleUserSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int roleGpSave(HttpServletRequest request,@RequestBody RoleGpUserVO roleGpUserVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpUserVO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		return sm06Service.saveRoleUser(egovMap);
	}
}

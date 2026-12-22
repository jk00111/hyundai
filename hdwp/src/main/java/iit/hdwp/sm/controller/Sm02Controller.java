package iit.hdwp.sm.controller;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.service.Sm02Service;
import iit.hdwp.sm.vo.RoleGpMenuVO;
import iit.hdwp.sm.vo.RoleGpVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm02Controller {

	@Autowired
    private Sm02Service sm02Service;

	/**
	 * 권한관리 화면 이동
	 * @return "/sm/sm02"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm02.hdwp")
    public String sm02() throws Exception {
        return "/sm/sm0201M";
    }

    /**
	 * 권한그룹 목록 조회
	 *
	 * @param MenuVO
	 * @return List<RoleGpVO>
	 * @throws Exception
	 * @retrun List<RoleGpVO>
	 */
	@RequestMapping("sm/selectRoleGpList.hdwp")
	@ResponseBody
	public List<RoleGpVO> selectRoleGpList(HttpServletRequest request, RoleGpVO roleGpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpVO);
		return sm02Service.selectRoleGpList(egovMap);
	}

	/**
	 * 권한별 메뉴 목록 조회
	 *
	 * @param MenuVO
	 * @return List<roleGpMenuVO>
	 * @throws Exception
	 * @retrun List<roleGpMenuVO>
	 */
	@RequestMapping(value = "sm/selectRoleMenuList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<RoleGpMenuVO> selectRoleMenuList(HttpServletRequest request, @RequestBody RoleGpMenuVO roleGpMenuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpMenuVO);
		return sm02Service.selectRoleMenuList(egovMap);
	}


	/**
	 * 권한그룹 저장
	 *
	 * @param MenuVO
	 * @return List<roleGpVO>
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/roleGpSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int roleGpSave(HttpServletRequest request,@RequestBody RoleGpVO roleGpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpVO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		return sm02Service.roleGpSave(egovMap);
	}

	/**
	 * 권한별 메뉴 저장
	 *
	 * @param MenuVO
	 * @return List<roleGpMenuVO>
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/roleMenuSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int roleGpSave(HttpServletRequest request,@RequestBody RoleGpMenuVO roleGpMenuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpMenuVO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		return sm02Service.roleMenuSave(egovMap);
	}

}

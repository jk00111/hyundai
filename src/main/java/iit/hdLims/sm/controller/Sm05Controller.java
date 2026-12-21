package iit.hdLims.sm.controller;

import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.service.Sm05Service;
import iit.hdLims.sm.vo.RoleGpMenuVO;
import iit.hdLims.sm.vo.RoleGpVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm05Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm05Service sm05Service;

	/**
	 * 권한관리 화면 이동
	 * @return "/sm/sm02"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm05.lims")
    public String sm02() throws Exception {
        return "/sm/sm0501M";
    }

    /**
	 * 권한그룹 목록 조회
	 *
	 * @param MenuVO
	 * @return List<RoleGpVO>
	 * @throws Exception
	 * @retrun List<RoleGpVO>
	 */
	@RequestMapping("sm/selectRoleGpList.lims")
	@ResponseBody
	public List<RoleGpVO> selectRoleGpList(HttpServletRequest request, RoleGpVO roleGpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpVO);
		return sm05Service.selectRoleGpList(egovMap);
	}

	/**
	 * 권한별 메뉴 목록 조회
	 *
	 * @param MenuVO
	 * @return List<roleGpMenuVO>
	 * @throws Exception
	 * @retrun List<roleGpMenuVO>
	 */
	@RequestMapping(value = "sm/selectRoleMenuList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<RoleGpMenuVO> selectRoleMenuList(HttpServletRequest request, @RequestBody RoleGpMenuVO roleGpMenuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpMenuVO);
		return sm05Service.selectRoleMenuList(egovMap);
	}


	/**
	 * 권한그룹 저장
	 *
	 * @param MenuVO
	 * @return List<roleGpVO>
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/roleGpSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int roleGpSave(HttpServletRequest request,@RequestBody RoleGpVO roleGpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpVO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		return sm05Service.roleGpSave(egovMap);
	}

	/**
	 * 권한별 메뉴 저장
	 *
	 * @param MenuVO
	 * @return List<roleGpMenuVO>
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/roleMenuSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int roleGpSave(HttpServletRequest request,@RequestBody RoleGpMenuVO roleGpMenuVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpMenuVO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		return sm05Service.roleMenuSave(egovMap);
	}

}

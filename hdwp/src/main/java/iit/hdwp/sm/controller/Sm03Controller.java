package iit.hdwp.sm.controller;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sm.service.Sm03Service;
import iit.hdwp.sm.vo.RoleGpMenuVO;
import iit.hdwp.sm.vo.RoleGpUserVO;
import iit.hdwp.sm.vo.RoleGpVO;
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

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sm03Controller {

	@Autowired
    private Sm03Service sm03Service;

	/**
	 * 사용자별 권한관리 화면 이동
	 * @return "/sm/sm03"
	 * @exception Exception
	 */
    @RequestMapping(value="sm/sm03.hdwp")
    public String sm03(HttpServletRequest request, Model medel) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	medel.addAttribute("deptCd", userInfoVO.getDeptCd());
    	medel.addAttribute("rootDeptCd", userInfoVO.getRootDeptCd());
        return "/sm/sm0301M";
    }

    //sm03.selectRoleUserList

    /**
	 * 권한그룹 목록 조회
	 *
	 * @param MenuVO
	 * @return List<RoleGpVO>
	 * @throws Exception
	 * @retrun List<RoleGpVO>
	 */
	@RequestMapping(value="sm/selectRoleUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<RoleGpUserVO> selectRoleUserList(HttpServletRequest request, @RequestBody RoleGpUserVO roleGpUserVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpUserVO);
		return sm03Service.selectRoleUserList(egovMap);
	}

	/**
	 * 권한별 유저 저장
	 *
	 * @param MenuVO
	 * @return List<roleGpVO>
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sm/roleUserSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int roleGpSave(HttpServletRequest request,@RequestBody RoleGpUserVO roleGpUserVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(roleGpUserVO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		return sm03Service.saveRoleUser(egovMap);
	}

}

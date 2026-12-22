package iit.hdwp.cm.controller;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.cm.vo.Cm07VO;
import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm07Controller {
	static final Logger log = LogManager.getLogger();

	@Resource
	private Cm07Service cm07Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * 알림 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("cm/cm07.hdwp")
    public String cm07(Model model, Cm07VO cm07VO) throws Exception {
    	//System.out.println(cm07VO.getAlertId());
    	model.addAttribute("cm07VO", cm07VO);
        return "/cm/cm0701P";
    }

    /**
	 * 조직도 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping("cm/organizationList.hdwp")
	@ResponseBody
	public List<Cm07VO> organizationList(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectOrganizationList(egovMap);
	}
	/**
	 * 조직도 사용자 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping(value="cm/selectUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm07VO> selectUserList(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectUserList(egovMap);
	}
	/**
	 * 조직도 사용자 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping(value="cm/selectSelUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm07VO> selectSelUserList(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectSelUserList(egovMap);
	}
	/**
	 * 알람 그룹 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping("cm/selectGroupCombo.hdwp")
	@ResponseBody
	public List<Cm07VO> selectGroupCombo(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectGroupCombo(egovMap);
	}
	/**
	 * 알람 그룹 저장
	 *
	 * @param Cm07VO
	 * @return Int
	 * @throws Exception
	 * @retrun Int
	 */
	@RequestMapping(value="cm/alertGroupSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int alertGroupSave(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.alertGroupSave(egovMap);
	}
	/**
	 * 알람 그룹 삭제
	 *
	 * @param Cm07VO
	 * @return Cm07VO
	 * @throws Exception
	 * @retrun Cm07VO
	 */
	@RequestMapping("cm/alertGroupDelete.hdwp")
	@ResponseBody
	public int alertGroupDelete(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.alertGroupDelete(egovMap);
	}
	/**
	 * 알람 그룹 사원 목록 저장
	 *
	 * @param Cm07VO
	 * @return Cm07VO
	 * @throws Exception
	 * @retrun Cm07VO
	 */
	@RequestMapping(value="cm/alertGroupUserSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int alertGroupUserSave(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.alertGroupUserSave(egovMap);
	}
	/**
	 * 알람 그룹별 사원 목록 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping(value="cm/selectGroupUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm07VO> selectGroupUserList(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectGroupUserList(egovMap);
	}
	/**
	 * 페이지 별 알람 선택사원 목록 조회
	 *
	 * @param Cm07VO
	 * @return List<Cm07VO>
	 * @throws Exception
	 * @retrun List<Cm07VO>
	 */
	@RequestMapping(value="cm/selectAlertInfoUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm07VO> selectAlertInfoUserList(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectAlertInfoUserList(egovMap);
	}
	/**
	 * 페이지 별 조직도 체크 그룹 저장
	 *
	 * @param Cm07VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="cm/alertDeptGroupSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int alertDeptGroupSave(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.alertDeptGroupSave(map);
	}
	/**
	 * 페이지 별 조직도 체크 그룹 콤보 조회
	 *
	 * @param Cm07VO
	 * @return List<CodeVO>
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("cm/selectDeptMstCombo.hdwp")
	@ResponseBody
	public List<CodeVO> selectDeptMstCombo(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectDeptMstCombo(map);
	}
	/**
	 * 페이지 별 조직도 체크 그룹 상세 조회
	 *
	 * @param Cm07VO
	 * @return List<CodeVO>
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("cm/selectDeptMstDtlLst.hdwp")
	@ResponseBody
	public List<CodeVO> selectDeptMstDtlLst(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectDeptMstDtlLst(map);
	}
	/**
	 * 페이지 별 조직도 체크 그룹 삭제
	 *
	 * @param Cm07VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="cm/deleteAlertDeptGroup.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int deleteAlertDeptGroup(HttpServletRequest request, @RequestBody Cm07VO cm07VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.deleteAlertDeptGroup(map);
	}
	/**
	 * 상위부서 콤보 조회
	 *
	 * @param Cm07VO
	 * @return List<CodeVO>
	 * @throws Exception
	 * @retrun List<CodeVO>
	 */
	@RequestMapping("cm/selectParentDeptCombo.hdwp")
	@ResponseBody
	public List<CodeVO> selectParentDeptCombo(HttpServletRequest request, Cm07VO cm07VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(cm07VO);
		return cm07Service.selectParentDeptCombo(map);
	}
}


package iit.hdwp.cm.controller;

import java.util.List;

import iit.hdwp.cm.service.Cm11Service;
import iit.hdwp.cm.vo.Cm11VO;
import iit.hdwp.util.CommonUtil;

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
public class Cm11Controller {
	static final Logger log = LogManager.getLogger();

	@Resource
	private Cm11Service cm11service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;


	/**
	 * 결재 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("cm/cm11.hdwp")
    public String cm11(Model model, Cm11VO cm11VO) throws Exception {
    	model.addAttribute("cm11VO", cm11VO);
        return "/cm/cm1101P";
    }

    @RequestMapping("cm/cm211.hdwp")
    public String cm211(Model model, Cm11VO cm11VO) throws Exception {
    	model.addAttribute("cm11VO", cm11VO);
        return "/cm/cm21101P";
    }

    /**
	 * 조직도 조회
	 *
	 * @param Cm11VO
	 * @return List<Cm11VO>
	 * @throws Exception
	 * @retrun List<Cm11VO>
	 */
	@RequestMapping("cm/selectUserLabList.hdwp")
	@ResponseBody
	public List<Cm11VO> selectUserLabList(HttpServletRequest request, Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		//System.out.println("데이터 확인");
		return cm11service.selectUserLabList(egovMap);
	}

	@RequestMapping("cm/selectUserLabList211.hdwp")
	@ResponseBody
	public List<Cm11VO> selectUserLabList211(HttpServletRequest request, Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		//System.out.println("데이터 확인");
		return cm11service.selectUserLabList211(egovMap);
	}

	/**
	 * 결재 그룹 조회
	 *
	 * @param Cm11VO
	 * @return List<Cm11VO>
	 * @throws Exception
	 * @retrun List<Cm11VO>
	 */
	@RequestMapping("cm/selectApprGroupCombo.hdwp")
	@ResponseBody
	public List<Cm11VO> selectApprGroupCombo(HttpServletRequest request,Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.selectApprGroupCombo(egovMap);
	}
	/**
	 * 결재 그룹 저장
	 *
	 * @param Cm11VO
	 * @return Int
	 * @throws Exception
	 * @retrun Int
	 */
	@RequestMapping(value="cm/apprGroupSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int apprGroupSave(HttpServletRequest request, @RequestBody Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.apprGroupSave(egovMap);
	}
	/**
	 * 알람 그룹 삭제
	 *
	 * @param Cm11VO
	 * @return Cm11VO
	 * @throws Exception
	 * @retrun Cm11VO
	 */
	@RequestMapping("cm/apprGroupDelete.hdwp")
	@ResponseBody
	public int apprGroupDelete(HttpServletRequest request, Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.apprGroupDelete(egovMap);
	}
	/**
	 * 결재 그룹 사원 목록 저장
	 *
	 * @param Cm11VO
	 * @return Cm11VO
	 * @throws Exception
	 * @retrun Cm11VO
	 */
	@RequestMapping(value="cm/apprGroupUserSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int apprGroupUserSave(HttpServletRequest request, @RequestBody Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.apprGroupUserSave(egovMap);
	}
	/**
	 * 결재 그룹별 사원 목록 조회
	 *
	 * @param Cm11VO
	 * @return List<Cm11VO>
	 * @throws Exception
	 * @retrun List<Cm11VO>
	 */
	@RequestMapping(value="cm/selectApprGroupUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm11VO> selectApprGroupUserList(HttpServletRequest request, @RequestBody Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.selectApprGroupUserList(egovMap);
	}
	/**
	 * 페이지 별 결재 선택사원 목록 조회
	 *
	 * @param Cm11VO
	 * @return List<Cm11VO>
	 * @throws Exception
	 * @retrun List<Cm11VO>
	 */
	@RequestMapping(value="cm/selectApprLineDtl.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm11VO> selectApprLineDtl(HttpServletRequest request, @RequestBody Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.selectApprLineDtl(egovMap);
	}
	/**
	 * 결재 진행상태 확인
	 *
	 * @param Cm11VO
	 * @return List<Cm11VO>
	 * @throws Exception
	 * @retrun List<Cm11VO>
	 */
	@RequestMapping("cm11/selectApprState.hdwp")
	@ResponseBody
	public int selectApprState(HttpServletRequest request, Cm11VO cm11VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm11VO);
		return cm11service.selectApprState(egovMap);
	}
}

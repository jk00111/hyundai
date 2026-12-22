package iit.hdwp.cm.controller;

import java.util.List;

import iit.hdwp.cm.service.Cm06Service;
import iit.hdwp.cm.vo.Cm06VO;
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
public class Cm06Controller {
	static final Logger log = LogManager.getLogger();

	@Resource
	private Cm06Service cm06Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * 알림(SMS) 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("cm/cm06.hdwp")
    public String cm06(Model model, Cm06VO cm06VO) throws Exception {
    	//key가 넘어왔을때 기본 정보도 함께 조회
    	if(cm06VO.getSmsId() != null && !"".equals(cm06VO.getSmsId())) {
    		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
    		model.addAttribute("cm06VO", cm06Service.selectSmsInfo(egovMap));
    	} else
    		model.addAttribute("cm06VO", cm06VO);
        return "/cm/cm0601P";
    }
    /**
	 * sms 그룹 조회
	 *
	 * @param Cm06VO
	 * @return List<Cm06VO>
	 * @throws Exception
	 * @retrun List<Cm06VO>
	 */
	@RequestMapping("cm/selectSmsGroupCombo.hdwp")
	@ResponseBody
	public List<Cm06VO> selectSmsGroupCombo(HttpServletRequest request, Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.selectSmsGroupCombo(egovMap);
	}
	/**
	 * sms 그룹 저장
	 *
	 * @param Cm06VO
	 * @return Int
	 * @throws Exception
	 * @retrun Int
	 */
	@RequestMapping(value="cm/smsGroupSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int smsGroupSave(HttpServletRequest request, @RequestBody Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.smsGroupSave(egovMap);
	}
	/**
	 * sms 그룹 삭제
	 *
	 * @param Cm06VO
	 * @return Cm06VO
	 * @throws Exception
	 * @retrun Cm06VO
	 */
	@RequestMapping("cm/smsGroupDelete.hdwp")
	@ResponseBody
	public int smsGroupDelete(HttpServletRequest request, Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.smsGroupDelete(egovMap);
	}
	/**
	 * sms 그룹 사원 목록 저장
	 *
	 * @param Cm06VO
	 * @return Cm06VO
	 * @throws Exception
	 * @retrun Cm06VO
	 */
	@RequestMapping(value="cm/smsGroupUserSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int smsGroupUserSave(HttpServletRequest request, @RequestBody Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.smsGroupUserSave(egovMap);
	}
	/**
	 * sms 그룹별 사원 목록 조회
	 *
	 * @param Cm06VO
	 * @return List<Cm06VO>
	 * @throws Exception
	 * @retrun List<Cm06VO>
	 */
	@RequestMapping(value="cm/selectSmsGroupUserList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm06VO> selectSmsGroupUserList(HttpServletRequest request, @RequestBody Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.selectSmsGroupUserList(egovMap);
	}
	/**
	 * sms 페이지별 전송 사원 목록 조회
	 *
	 * @param Cm06VO
	 * @return List<Cm06VO>
	 * @throws Exception
	 * @retrun List<Cm06VO>
	 */
	@RequestMapping(value="cm/selectsmsInfoUser.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Cm06VO> selectsmsInfoUser(HttpServletRequest request, @RequestBody Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.selectsmsInfoUser(egovMap);
	}
	/**
	 * sms 페이지별 전송 사원 목록 조회
	 *
	 * @param Cm06VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping("cm/deleteSmsAllReLst.hdwp")
	@ResponseBody
	public int deleteSmsAllReLst(HttpServletRequest request, Cm06VO cm06VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cm06VO);
		return cm06Service.deleteSmsAllReLst(egovMap);
	}
}

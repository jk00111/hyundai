package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar01Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArLabelVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArSmpVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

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
public class Ar01Controller {

	@Autowired
	private Ar01Service ar01Service;

	/**
	 * @Method 의뢰 목록 페이지 전환
	 * @Date 2016. 4. 25.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 목록화면
	 * @return String
	 */
	@RequestMapping("/ar/ar0101M.lims")
	public String ar0101M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0101M";
	}

	/**
	 * @Method 의뢰/목록 페이지 전환
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰/목록 화면
	 * @return String
	 */
	@RequestMapping("/ar/ar0101T.lims")
	public String ar0101T(HttpServletRequest request, Model model, ArReqVO arReqVO, String srcType) throws Exception {
		model.addAttribute("srcType", srcType);
		return "ar/ar0101T";
	}

	/**
	 * @Method 의뢰 등록 페이지 전환
	 * @Date 2016. 4. 25.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 등록화면
	 * @return String
	 */
	@RequestMapping("/ar/ar0101I.lims")
	public String ar0101I(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		map.put("rsfcSe", "L30003");
		arReqVO = ar01Service.selectArReq(map);
		model.addAttribute("arReqVO", arReqVO);
		return "ar/ar0101I";
	}

	/**
	 * @Method selectListReq
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 목록 조회
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ar01/selectListReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("labDeptCd", session.getLabDeptCd());
		return ar01Service.selectListReq(egovMap);
	}

	/**
	 * @Method selectListSmp
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 시료 목록 조회
	 * @return List<ArSmpVO>
	 */
	@RequestMapping(value="ar01/selectListSmp.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArSmpVO> selectListSmp(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		return ar01Service.selectListSmp(egovMap);
	}

	/**
	 * @Method selectListItm
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰시료 시험항목 조회
	 * @return List<ArSmpVO>
	 */
	@RequestMapping(value="ar01/selectListItm.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArItmVO> selectListItm(HttpServletRequest request, @RequestBody ArItmVO arItmVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return ar01Service.selectListItm(egovMap);
	}

	/**
	 * @Method saveArReq
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 저장
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar01/saveArReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveArReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("userIp", session.getUserIp());
		return ar01Service.saveArReq(egovMap);
	}


	/**
	 * @Method saveArSmp
	 * @Date 2016. 5. 2.
	 * @EditHistory
	 *
	 * @Discript
	 * 시료저장
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar01/saveArSmp.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveArSmp(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		return ar01Service.saveArSmp(arReqVO);
	}

	/**
	 * @Method saveArSmp
	 * @Date 2016. 5. 2.
	 * @EditHistory
	 *
	 * @Discript
	 * 시료저장
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar01/saveArItm.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveArItm(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		arReqVO.setUserIp(session.getUserIp());
		return ar01Service.saveArItm(arReqVO);
	}

	/**
	 * @Method deleteArSmp
	 * @Date 2016. 5. 2.
	 * @EditHistory
	 *
	 * @Discript
	 * 시료삭제(항목도 같이 삭제)
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar01/deleteArSmp.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO deleteArSmp(HttpServletRequest request, @RequestBody ArReqVO arReq) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReq.setChngId(session.getUserId());
		arReq.setUserIp(session.getUserIp());
		arReq = ar01Service.deleteArSmp(arReq);
		arReq.setMessage("SUCESS");
		return arReq;
	}

	@RequestMapping(value="ar01/deleteArItm.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO deleteArItm(HttpServletRequest request, @RequestBody ArReqVO arReq) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReq.setChngId(session.getUserId());
		arReq.setUserIp(session.getUserIp());
		arReq = ar01Service.deleteArItm(arReq);
		arReq.setMessage("SUCESS");
		return arReq;
	}

	/**
	 * 표시사항검토의뢰 정보 저장
	 */
	 @RequestMapping(value="ar/insertLabelReq.lims", method=RequestMethod.POST)
     @ResponseBody
     public int insertLabelReq(HttpServletRequest request, @RequestBody ArLabelVO arLabelVO) throws Exception {
         EgovMap egovMap = CommonUtil.voToEgovMap(arLabelVO);
         return ar01Service.insertLabelReq(egovMap);
     }

	 /**
	 * @Method smpCopy
	 * @Date 2016. 5. 27.
	 * @EditHistory
	 *
	 * @Discript
	 * 시료복사
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar01/smpCopy.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO smpCopy(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return ar01Service.smpCopy(egovMap);
	}

	/**
	 * @Method cancleArReq
	 * @Date 2016. 6. 17.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰취소
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar01/cancleArReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO cancleArReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("userIp", session.getUserIp());
		ar01Service.cancleArReq(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

	/**
	 * @Method addSmpsItms
	 * @Date 2016. 6. 30.
	 * @EditHistory
	 *
	 * @Discript
	 * 복수의 시료를 기존에 입력되어 있던 시험항목을 제거하고 시험항목을 일괄 등록한다/
	 * @return List<ArSmpVO>
	 */
	@RequestMapping(value="ar01/addSmpsItms.lims", method=RequestMethod.POST)
	@ResponseBody
	public String addSmpsItms(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		return ar01Service.addSmpsItms(egovMap);
	}
}

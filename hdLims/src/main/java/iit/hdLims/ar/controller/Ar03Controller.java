package iit.hdLims.ar.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ar.service.Ar01Service;
import iit.hdLims.ar.service.Ar03Service;
import iit.hdLims.ar.vo.ArReqAppVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.vo.RoleGpUserVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ar03Controller {

	@Autowired
	private Ar01Service ar01Service;

	@Autowired
	private Ar03Service ar03Service;

	/**
	 * @Method ar0301T
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 기술책임자확인/목록 탭
	 * @return String
	 */
	@RequestMapping("/ar/ar0301T.lims")
	public String ar0301T(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0301T";
	}

	/**
	 * @Method ar0302T
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 품질책임자확인/목록 탭
	 * @return String
	 */
	@RequestMapping("/ar/ar0302T.lims")
	public String ar0302T(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0302T";
	}

	/**
	 * @Method ar0101M
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 접수목록(기술)
	 * @return String
	 */
	@RequestMapping("/ar/ar0301M.lims")
	public String ar0301M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0301M";
	}

	/**
	 * @Method ar0101M
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 접수목록(품질)
	 * @return String
	 */
	@RequestMapping("/ar/ar0302M.lims")
	public String ar0302M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0302M";
	}

	/**
	 * @Method ar0301I
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 기술책임자확인 화면
	 * @return String
	 */
	@RequestMapping("/ar/ar0301I.lims")
	public String ar0301I(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		String skilId = arReqVO.getSkilId();
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		arReqVO = ar01Service.selectArReq(map);
		arReqVO.setSkilId(skilId);
		model.addAttribute("arReqVO", arReqVO);
		return "ar/ar0301I";
	}

	/**
	 * @Method saveReqLabSkilCheck
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 기술책임자확인 저장
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar03/saveReqLabSkilCheck.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveReqLabSkilCheck(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		return ar03Service.saveReqLabSkilCheck(arReqVO);
	}
	/**
	 * @Method saveReqLabSkilDel
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 기술책임자확인 취소
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar03/saveReqLabSkilDel.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveReqLabSkilDel(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		return ar03Service.saveReqLabSkilDel(arReqVO);
	}

	/**
	 * @Method ar0302I
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 품질책임자 승인 화면
	 * @return String
	 */
	@RequestMapping("/ar/ar0302I.lims")
	public String ar0302I(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		arReqVO = ar01Service.selectArReq(map);
		model.addAttribute("arReqVO", arReqVO);
		return "ar/ar0302I";
	}

	/**
	 * @Method approvalQult
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 품질책임자 승인
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar03/approvalQult.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO approvalQult(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		return ar03Service.approvalQult(arReqVO);
	}
	/**
	 * @Method approvalQult
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 품질책임자 승인
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar03/approvalQultMtl.lims", method=RequestMethod.POST)
	@ResponseBody
	public String approvalQultMtl(HttpServletRequest request, @RequestBody ArReqAppVO dto) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		for (int i = 0; i < dto.getList().size(); i++) {
			System.err.println("data:"+dto.getList().get(i).getReqNo());
			ArReqVO reqVO = new ArReqVO();
			reqVO.setChngId(session.getUserId());
			reqVO.setReqNo(dto.getList().get(i).getReqNo());
			//reqVO.setApprId(session.getUserId());
			ar03Service.approvalQult(reqVO);
		}
		return "SUCESS";
	}


	/**
	 * @Method cancleQult
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 품질책임자 반려
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar03/cancleQult.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO cancleQult(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		return ar03Service.cancleQult(arReqVO);
	}


}


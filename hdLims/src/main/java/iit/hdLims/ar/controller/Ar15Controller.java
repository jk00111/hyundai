package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar15Service;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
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
public class Ar15Controller {

	@Autowired
	private Ar15Service ar15Service;

	@RequestMapping("/ar/ar1501M.lims")
	public String ar1501M(HttpServletRequest request, Model model, ArReqVO arReqVO, String srcType) throws Exception {
		model.addAttribute("srcType", srcType);
		return "ar/ar1501M";
	}

	@RequestMapping(value="ar/ar1501P.lims")
    public String ar1501P(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		model.addAttribute("arReqVO", arReqVO);
		return "/ar/pop/ar1501P";
    }

	@RequestMapping(value="ar15/selectListReqStatus.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListReqStatus(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		return ar15Service.selectListReqStatus(egovMap);
	}

	@RequestMapping(value="ar15/reqCopy.lims", method=RequestMethod.POST)
	@ResponseBody
	public String reqCopy(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar15Service.reqCopy(egovMap);
		return "success";
	}

	@RequestMapping(value="/ar15/skillApprReturn.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO skillApprReturn(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		ar15Service.skillApprReturn(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

	//결재상신일자 조회
	@RequestMapping(value="ar15/selectListApprRgtDtl.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArItmVO> selectListApprRgtDtl(HttpServletRequest request, ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		return ar15Service.selectListApprRgtDtl(egovMap);
	}
}

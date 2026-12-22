package iit.hdwp.ap.controller;

import java.util.List;

import iit.hdwp.ap.service.Ap09Service;
import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.util.CommonUtil;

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
public class Ap09Controller {

	@Autowired
    private Ap09Service ap09Service;

	/**
	 * 결재 업무 상세보기 화면
	 * @return "/ap/ap0401m"
	 * @exception Exception
	 */
	@RequestMapping(value="ap/ap09p.hdwp")
    public String apprReject(HttpServletRequest request, Model model ,ApprVO apprVO) throws Exception {
		//EgovMap map = CommonUtil.voToEgovMap(apprVO);
		model.addAttribute("apprVO", apprVO);
		return apprVO.getDetailUrl();
    }

	/**
	 * 결재 업무 알람정보
	 * @return apprVO
	 * @exception Exception
	 */
	@RequestMapping(value="ap/alertInfo.hdwp")
    public ApprVO alertInfo(HttpServletRequest request, Model model ,ApprVO apprVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(apprVO);
		apprVO.setAlertInfo(ap09Service.selectAlertInfo(map));
		return apprVO;
    }

	/**
	 * 결재 업무 SMS정보
	 * @return apprVO
	 * @exception Exception
	 */
	@RequestMapping(value="ap/smsInfo.hdwp")
    public ApprVO smsInfo(HttpServletRequest request, Model model ,ApprVO apprVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(apprVO);
		apprVO.setSmsInfo(ap09Service.selectSmsInfo(map));
		return apprVO;
    }

	/**
	 * 결재 정보
	 * @return apprVO
	 * @exception Exception
	 */
	@RequestMapping(value="ap/apprInfo.hdwp", method=RequestMethod.POST)
	@ResponseBody
    public List<ApprVO> apprInfo(HttpServletRequest request, Model model, @RequestBody ApprVO apprVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(apprVO);
		return ap09Service.selectApprInfo(map);
    }

	/**
	 * 결재 정보
	 * @return apprVO
	 * @exception Exception
	 */
	@RequestMapping(value="ap/saveApprState.hdwp", method=RequestMethod.POST)
	@ResponseBody
    public Integer saveApprState(HttpServletRequest request, Model model, @RequestBody ApprVO apprVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(apprVO);
		return ap09Service.saveApprState(map);
    }

}

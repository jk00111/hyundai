package iit.hdwp.in.controller;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.service.In05Service;
import iit.hdwp.in.vo.In01VO;
import iit.hdwp.in.vo.In05VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class In05Controller {

	@Autowired
	private In05Service in05Service;

	@Autowired
	private Cm07Service cm07Service;

	/**
	 * 수입검사
	 *
	 * @return "/in/in0501m"
	 * @exception Exception
	 */
	@RequestMapping(value = "in/in0501m.hdwp")
	public String selectImpisList() throws Exception {
		return "/in/in0501m";

	}

	/**
	 * 수입검사강화
	 *
	 * @return "/in/in0501i"
	 * @exception Exception
	 */
	@RequestMapping("in/in0501i.hdwp")
	public String ImpisSave(HttpServletRequest request, Model model, In05VO in05VO) throws Exception {
		boolean auth = false;
		String impisIdx = null;
		if (in05VO.getImpisIdx() == null) {
			auth = true;
		} else {
			UserInfoVO UserInfoVO = SessionCheck.getSession(request);
			if (in05VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn()))  {
				auth = true;
			}
			impisIdx = in05VO.getImpisIdx();

			//알람해제
			if(Strings.isNotEmpty(in05VO.getAlertId())){
				EgovMap egovMap = CommonUtil.voToEgovMap(in05VO);
				egovMap.put("userId", UserInfoVO.getUserId());
				cm07Service.alertInfoConfmDtUpdate(egovMap);
			}

		}
		model.addAttribute("auth", auth);
		model.addAttribute("impisIdx", impisIdx);
		model.addAttribute("viewMode", in05VO.getViewMode());
		return "/in/in0501i";

	}

	/**
	 * 수입검사강화 저장
	 *
	 * @param In05iVO
	 * @return List<In05iVO>
	 * @throws Exception
	 * @retrun List<In05iVO>
	 */
	@RequestMapping(value = "in/impisSave.hdwp", method = RequestMethod.POST)
	@ResponseBody
	public int impisSave(HttpServletRequest request, @RequestBody In05VO in05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in05VO);
		return in05Service.impisSave(egovMap);
	}

	/**
	 * 수입검사강화 임시저장
	 *
	 * @param In05iVO
	 * @return List<In05iVO>
	 * @throws Exception
	 * @retrun List<In05iVO>
	 */
	@RequestMapping(value = "in/impisSaveTemp.hdwp", method = RequestMethod.POST)
	@ResponseBody
	public int impisSaveTemp(HttpServletRequest request, @RequestBody In05VO in05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in05VO);
		return in05Service.impisSaveTemp(egovMap);
	}

	/**
	 * 수입검사강화 조회
	 *
	 * @param In05mVO
	 * @return List<In05mVO>
	 * @throws Exception
	 * @retrun List<In05mVO>
	 */
	@RequestMapping("in/selectImpisList.hdwp")
	@ResponseBody
	public List<In05VO> selectImpisList(HttpServletRequest request, In05VO In05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In05VO);
		return in05Service.selectImpisList(egovMap);
	}

	/**
	 * 수입검사 상세보기
	 *
	 * @param In05VO
	 * @return In05VO
	 * @exception Exception
	 */
	@RequestMapping(value = "in/selectImpis.hdwp")
	@ResponseBody
	public In05VO selectImpis(HttpServletRequest request, In05VO in05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in05VO);
		return in05Service.selectImpis(egovMap);
	}

	/**
	 * 수입검사 삭제
	 *
	 * @param In05VO
	 * @return List<In05VO>
	 * @throws Exception
	 * @retrun List<In05VO>
	 */
	@RequestMapping("in/impisDelete.hdwp")
	@ResponseBody
	public int impisDelete(HttpServletRequest request, In05VO In05VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In05VO);
		return in05Service.impisDelete(egovMap);
	}

	@RequestMapping(value="in/pop/in0501p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,In05VO in05VO) throws Exception {
		model.addAttribute("in05VO", in05VO);
		return "in/pop/in0501p";
    }
}

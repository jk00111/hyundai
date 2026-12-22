package iit.hdwp.in.controller;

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
import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.service.In07Service;
import iit.hdwp.in.vo.In07VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

@Controller
public class In07Controller {

	@Autowired
	private In07Service in07Service;

	@Autowired
	private Cm07Service cm07Service;

	/**
	 * 수입부적합
	 *
	 * @return "/in/in0701m"
	 * @exception Exception
	 */
	@RequestMapping(value = "in/in0701m.hdwp")
	public String selectImpisList() throws Exception {
		return "/in/in0701m";

	}

	/**
	 * 수입부적합
	 *
	 * @return "/in/in0701i"
	 * @exception Exception
	 */
	@RequestMapping("in/in0701i.hdwp")
	public String ImpisSave(HttpServletRequest request, Model model, In07VO in07VO) throws Exception {
		boolean auth = false;
		String impisNonIdx = null;
		if (in07VO.getImpisNonIdx() == null) {
			auth = true;
		} else {
			UserInfoVO UserInfoVO = SessionCheck.getSession(request);
			if (in07VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn()))  {
				auth = true;
			}
			impisNonIdx = in07VO.getImpisNonIdx();

			//알람해제
			if(Strings.isNotEmpty(in07VO.getAlertId())){
				EgovMap egovMap = CommonUtil.voToEgovMap(in07VO);
				egovMap.put("userId", UserInfoVO.getUserId());
				cm07Service.alertInfoConfmDtUpdate(egovMap);
			}

		}
		model.addAttribute("auth", auth);
		model.addAttribute("impisNonIdx", impisNonIdx);
		model.addAttribute("viewMode", in07VO.getViewMode());
		return "/in/in0701i";

	}

	/**
	 * 수입부적합 저장
	 *
	 * @param In07iVO
	 * @return List<In07iVO>
	 * @throws Exception
	 * @retrun List<In07iVO>
	 */
	@RequestMapping(value = "in/impisNonSave.hdwp", method = RequestMethod.POST)
	@ResponseBody
	public int impisSave(HttpServletRequest request, @RequestBody In07VO in07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in07VO);
		return in07Service.impisSave(egovMap);
	}

	/**
	 * 수입부적합 임시저장
	 *
	 * @param In07iVO
	 * @return List<In07iVO>
	 * @throws Exception
	 * @retrun List<In07iVO>
	 */
	@RequestMapping(value = "in/impisNonSaveTemp.hdwp", method = RequestMethod.POST)
	@ResponseBody
	public int impisSaveTemp(HttpServletRequest request, @RequestBody In07VO in07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in07VO);
		return in07Service.impisSaveTemp(egovMap);
	}

	/**
	 * 수입부적합 조회
	 *
	 * @param In07mVO
	 * @return List<In07mVO>
	 * @throws Exception
	 * @retrun List<In07mVO>
	 */
	@RequestMapping("in/selectImpisNonList.hdwp")
	@ResponseBody
	public List<In07VO> selectImpisList(HttpServletRequest request, In07VO In07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In07VO);
		return in07Service.selectImpisList(egovMap);
	}

	/**
	 * 수입부적합상세보기
	 *
	 * @param In07VO
	 * @return In07VO
	 * @exception Exception
	 */
	@RequestMapping(value = "in/selectImpisNon.hdwp")
	@ResponseBody
	public In07VO selectImpis(HttpServletRequest request, In07VO in07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in07VO);
		return in07Service.selectImpis(egovMap);
	}

	/**
	 * 수입부적합 삭제
	 *
	 * @param In07VO
	 * @return List<In07VO>
	 * @throws Exception
	 * @retrun List<In07VO>
	 */
	@RequestMapping("in/impisNonDelete.hdwp")
	@ResponseBody
	public int impisDelete(HttpServletRequest request, In07VO In07VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In07VO);
		return in07Service.impisDelete(egovMap);
	}

	@RequestMapping(value="in/pop/in0701p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,In07VO in07VO) throws Exception {
		model.addAttribute("in07VO", in07VO);
		return "in/pop/in0701p";
    }


}

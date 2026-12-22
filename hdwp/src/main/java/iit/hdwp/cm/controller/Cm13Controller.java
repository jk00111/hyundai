package iit.hdwp.cm.controller;

import iit.hdwp.cm.service.Cm13Service;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm13Controller {

	@Autowired
	private Cm13Service cm13Service;

	/**
	 * 연구실사용자 팝업
	 * @return "/cm/pop/cm1201P"
	 * @exception Exception
	 */
    @RequestMapping(value="cm/cm1301P.hdwp")
    public String cm1301P() throws Exception {
    	return "/cm/pop/cm1301P";
    }

	/**
	 * 연구실사용자 팝업
	 * @return "/cm/pop/cm1201P"
	 * @exception Exception
	 */
    @RequestMapping(value="cm/cm1302P.hdwp")
    public String cm1302P() throws Exception {
    	return "/cm/pop/cm1302P";
    }

    /**
	 * 연구실사용자 조회
	 *
	 * @param Cm12VO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<Cm12VO>
	 */
	@RequestMapping("cm/selectListLabUser.hdwp")
	@ResponseBody
	public List<UserInfoVO> selectBrandList(HttpServletRequest request, UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return cm13Service.selectListLabUser(egovMap);
	}

	@RequestMapping("cm/selectListLabUserAdd.hdwp")
	@ResponseBody
	public List<UserInfoVO> selectListLabUserAdd(HttpServletRequest request, UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return cm13Service.selectListLabUserAdd(egovMap);
	}

  /**
	 * 전체사용자 조회
	 *
	 * @param Cm12VO
	 * @return List<UserInfoVO>
	 * @throws Exception
	 * @retrun List<Cm12VO>
	 */
	@RequestMapping("cm/selectListLabUser2.hdwp")
	@ResponseBody
	public List<UserInfoVO> selectBrandList2(HttpServletRequest request, UserInfoVO userInfoVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		return cm13Service.selectListLabUser2(egovMap);
	}

	/**
	 * 연구실사용자 팝업(위생안전파트,품질보증파트 사용자 추가)
	 */
    @RequestMapping(value="cm/cm1303P.hdwp")
    public String cm1303P() throws Exception {
    	return "/cm/pop/cm1303P";
    }
}

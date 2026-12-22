package iit.hdwp.sc.controller;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sc.service.Sc04Service;
import iit.hdwp.sc.vo.Sc04VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sc04Controller {
	@Autowired
	private Sc04Service Sc04Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * 온도측정 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc04.hdwp")
    public String sc04(Model model, Sc04VO sc04VO) throws Exception {
    	model.addAttribute("sc04VO", sc04VO);
        return "/sc/sc0401M";
    }
    /**
	 * 온도측정 목록 조회
	 *
	 * @param Sc04VO
	 * @return List<Sc04VO>
	 * @throws Exception
	 * @retrun List<Sc04VO>
	 */
	@RequestMapping("sc/selectTprtMsrList.hdwp")
	@ResponseBody
	public List<Sc04VO> selectTprtMsrList(HttpServletRequest request, Sc04VO sc04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc04VO);
		return Sc04Service.selectTprtMsrList(egovMap);
	}
	/**
	 * 온도측정 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0401I.hdwp")
    public String sc0401I(Model model, Sc04VO sc04VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(sc04VO);
    	//조회...후 데이터 얻어오기 detail 화면단
    	if(egovMap.get("saveType") != null && "detail".equals(egovMap.get("saveType")))
    		model.addAttribute("sc04VO", Sc04Service.selectSc0401IDetail(egovMap));
    	else
    		model.addAttribute("sc04VO", sc04VO);

        return "/sc/sc0401I";
    }
    /**
	 * 온도측정 저장
	 *
	 * @param Sc04VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sc/sc0401ISave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int sc0401ISave(HttpServletRequest request, @RequestBody Sc04VO sc04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc04VO);
		return Sc04Service.sc0401ISave(egovMap);
	}
    /**
   	 * 온도측정 목록 상세보기 조회
   	 *
   	 * @param Sc04VO
   	 * @return List<Sc04VO>
   	 * @throws Exception
   	 * @retrun List<Sc04VO>
   	 */
   	@RequestMapping("sc/selectSc0401IDetailList.hdwp")
   	@ResponseBody
   	public List<Sc04VO> selectSc0401IDetailList(HttpServletRequest request, Sc04VO sc04VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc04VO);
   		return Sc04Service.selectSc0401IDetailList(egovMap);
   	}
   	/**
	 * 온도측정 MSR 테이블 등록 중복여부(해당점, 등록일자, 점검자 동일한 경우)
	 *
	 * @param Sc04VO
	 * @return boolean
	 * @throws Exception
	 * @retrun boolean
	*/
	@RequestMapping("sc/sc0401ICheckSave.hdwp")
	@ResponseBody
	public boolean sc0401ICheckSave(HttpServletRequest request, Sc04VO sc04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc04VO);
		return Sc04Service.sc0401ICheckSave(egovMap);
	}

}

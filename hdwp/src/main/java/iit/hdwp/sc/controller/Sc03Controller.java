package iit.hdwp.sc.controller;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import iit.hdwp.sc.service.Sc03Service;
import iit.hdwp.sc.vo.Sc03VO;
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
public class Sc03Controller {
	@Autowired
	private Sc03Service sc03Service;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	/**
	 * 산가측정 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc03.hdwp")
    public String sc03(Model model, Sc03VO sc03VO) throws Exception {
    	model.addAttribute("sc03VO", sc03VO);
        return "/sc/sc0301M";
    }
    /**
	 * 산가측정 목록 조회
	 *
	 * @param Sc03VO
	 * @return List<Sc03VO>
	 * @throws Exception
	 * @retrun List<Sc03VO>
	 */
	@RequestMapping("sc/selectAcitMsrList.hdwp")
	@ResponseBody
	public List<Sc03VO> selectAcitMsrList(HttpServletRequest request, Sc03VO sc03VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc03VO);
		return sc03Service.selectAcitMsrList(egovMap);
	}
	/**
	 * 산가측정 상세보기 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0301I.hdwp")
    public String sc0301I(Model model, Sc03VO sc03VO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(sc03VO);
    	//조회...후 데이터 얻어오기 detail 화면단
    	if(egovMap.get("saveType") != null && "detail".equals(egovMap.get("saveType")))
    		model.addAttribute("sc03VO", sc03Service.selectSc0301IDetail(egovMap));
    	else
    		model.addAttribute("sc03VO", sc03VO);

        return "/sc/sc0301I";
    }
    /**
   	 * 산가측정 목록 상세보기 조회
   	 *
   	 * @param Sc03VO
   	 * @return List<Sc03VO>
   	 * @throws Exception
   	 * @retrun List<Sc03VO>
   	 */
   	@RequestMapping("sc/selectSc0301IDetailList.hdwp")
   	@ResponseBody
   	public List<Sc03VO> selectSc0301IDetailList(HttpServletRequest request, Sc03VO sc03VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc03VO);
   		return sc03Service.selectSc0301IDetailList(egovMap);
   	}
    /**
   	 * 산가측정 마스터 브랜드 목록 조회
   	 *
   	 * @param Sc03VO
   	 * @return List<Sc03VO>
   	 * @throws Exception
   	 * @retrun List<Sc03VO>
   	 */
   	@RequestMapping(value="sc/selectSc0301IBrandList.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public List<Sc03VO> selectSc0301IBrandList(HttpServletRequest request, @RequestBody Sc03VO sc03VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(sc03VO);
   		System.out.println("12345679" + egovMap.get("brofc"));
   		return sc03Service.selectSc0301IBrandList(egovMap);
   	}
   	/**
	 * 산가측정 저장
	 *
	 * @param Sc03VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	 */
	@RequestMapping(value="sc/sc0301ISave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int sc0301ISave(HttpServletRequest request, @RequestBody Sc03VO sc03VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc03VO);
		return sc03Service.sc0301ISave(egovMap);
	}
	/**
	 * 산가측정 MSR 테이블 등록 중복여부(해당점, 등록일자, 점검자 동일한 경우)
	 *
	 * @param Sc03VO
	 * @return boolean
	 * @throws Exception
	 * @retrun boolean
	*/
	@RequestMapping("sc/sc0301ICheckSave.hdwp")
	@ResponseBody
	public boolean sc0301ICheckSave(HttpServletRequest request, Sc03VO sc03VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc03VO);
		return sc03Service.sc0301ICheckSave(egovMap);
	}
}

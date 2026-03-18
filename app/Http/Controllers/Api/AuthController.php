<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rules\Password;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
    //  REGISTER 
    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users',
            'password' => [
                'required',
                Password::min(8)
                    ->mixedCase()
                    ->numbers()
                    ->symbols()
            ]
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => $validator->errors()
            ], 422);
        }

        $user = User::create([
            'name' => $request->name,
            'email' => strtolower($request->email),
            'password' => Hash::make($request->password)
        ]);

        $token = $user->createToken('API TOKEN')->plainTextToken;

        return response()->json([
            'status' => true,
            'message' => 'User Registered Successfully',
            'token' => $token
        ], 200);
    }

    //  LOGIN 
   public function login(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required'
        ]);
    
        $email = strtolower($request->email);
        $password = $request->password;
    
        //  Check if email exists
        $user = User::where('email', $email)->first();
    
        if (!$user) {
            return response()->json([
                'status' => false,
                'message' => 'Email does not exist'
            ], 404);
        }
    
        //  Check password
        if (!Hash::check($password, $user->password)) {
            return response()->json([
                'status' => false,
                'message' => 'Password is incorrect'
            ], 401);
        }
    
        //  Generate token
        $token = $user->createToken('API TOKEN')->plainTextToken;
    
        return response()->json([
            'status' => true,
            'message' => 'User Login Successfully',
            'token' => $token
        ], 200);
    }


    // reset-password
    public function resetPassword(Request $request)
    {
        $request->validate([
            'current_password' => 'required',
            'new_password' => [
                'required',
                // 'different:current_password',
                Password::min(8)
                    ->mixedCase()
                    ->numbers()
                    ->symbols()
            ]
        ]);

        $user = $request->user();
        
        if(!Hash::check($request->current_password,$user->password)){
            return response()->json([
                'status' => false,
                'message' => 'Current Password Are Not-Correct'
            ], 401);
        }
        if(Hash::check($request->new_password,$user->password)){
            return response()->json([
                'status' => false,
                'message' => 'New Password Same As Old Password so change your new password'
            ], 422);
        }

    //   update password
        $user->password = Hash::make($request->new_password);
        $user->save();
        
        $user->tokens()->delete();
    
        return response()->json([
            'status' => true,
            'message' => 'Password Reset Successfully'
        ]);
    }
   
    // FORGOT PASSWORD 
    public function forgotPassword(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'new_password' => [
                'required',
                'confirmed',
                Password::min(8)
                    ->mixedCase()
                    ->numbers()
                    ->symbols()
            ]
        ]);
    
        $email = strtolower($request->email);
    
        //  Check email exists   
        $user = User::where('email', $email)->first();
    
        if (!$user) {
            return response()->json([
                'status' => false,
                'message' => 'Email does not exist'
            ], 404);
        }
    
        //  Update password 
        $user->password = Hash::make($request->new_password);
        $user->save();
    
        return response()->json([
            'status' => true,
            'message' => 'Password reset successfully'
        ], 200);
    }

    //  LOGOUT
    public function logout(Request $request)
    {
        if ($request->user()) {
            $request->user()->tokens()->delete();
        }
    
        return response()->json([ 
            'status' => true,
            'message' => 'Logged out successfully'
        ]);
    }

    // profile 
    public function profile(Request $request)
    {
        $user = $request->user();

        return response()->json([
            'status' => true,
            'message' =>'user profile fetch successfully',
            'data' => [
                'status' => $user->id,
                'name' => $user->name,
                'email' => $user->email
            ]
        ]);
    }

    //  GET ALL USERS 
    public function getUsers()
    {
        $users = User::select('id', 'name', 'email')->get();
 
        return response()->json([
            'status' => true,
            'data' => $users
        ]);
    }

    //  GET SINGLE USER 
    public function getUserById($id)
    {
        $user = User::select('id', 'name', 'email')->find($id);

        if (!$user) {
            return response()->json([
                'status' => false,
                'message' => 'User not found'
            ], 404);
        }

        return response()->json([
            'status' => true,
            'data' => $user
        ]);
    }
}